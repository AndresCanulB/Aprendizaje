interface UserInterface {
  id: number;
  name: string;
}

const users: UserInterface[] = [
  {
    id: 1,
    name: "John Doe"
  },
  {
    id: 2,
    name: "Jane Doe"
  }
];

export const getUserById = (id: number, callback: (error?: string, user?: UserInterface) => void) => {
  const user = users.find((user) => user.id === id);

  user ? callback(undefined, user) : callback(`User not found with id ${id}`);
};
